From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jre8
Date: Tue, 15 Jul 2025 11:53:27 +0000
Message-ID: <425402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425402
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix-shell -p jre8
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
The entire log output is too long. The last part:

----- Build times -------
Start 2025-07-15 10:43:56
End   2025-07-15 10:56:54
00:00:15 corba
00:00:20 demos
00:01:40 docs
00:06:40 hotspot
00:00:19 images
00:00:10 jaxp
00:00:15 jaxws
00:02:50 jdk
00:00:21 langtools
00:00:08 nashorn
00:12:58 TOTAL
-------------------------
Finished building OpenJDK for target 'all'
buildPhase completed in 12 minutes 59 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/server:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/jli:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/security:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/security/policy:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/security/policy/limited:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/security/policy/unlimited:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/management:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/images:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/images/cursors:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/cmm:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/jfr:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/ext:
/nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/applet:
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Running phase: dropIconThemeCache
Running phase: fixupPhase
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/java (build ID c17ea9997c6095bc6abd322720c9a8c90f824b1c)
separate-debug-info: copying patched source files to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay...
/build /build/source
'source/common/autoconf/build-aux/config.guess' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/common/autoconf/build-aux/config.guess'
'source/common/autoconf/build-aux/config.sub' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/common/autoconf/build-aux/config.sub'
'source/configure' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/configure'
'source/hotspot/make/linux/adlc_updater' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/hotspot/make/linux/adlc_updater'
'source/hotspot/make/linux/makefiles/dtrace.make' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/hotspot/make/linux/makefiles/dtrace.make'
'source/hotspot/src/os/linux/vm/os_linux.cpp' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/hotspot/src/os/linux/vm/os_linux.cpp'
'source/jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java'
'source/jdk/src/share/classes/javax/swing/UIManager.java' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/jdk/src/share/classes/javax/swing/UIManager.java'
'source/jdk/src/share/classes/sun/security/ssl/TrustStoreManager.java' -> '/nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/src/overlay/source/jdk/src/share/classes/sun/security/ssl/TrustStoreManager.java'
/build/source
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/jjs (build ID 9ce9ab8c0666f56a87f1b820315fd79559be8755)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/keytool (build ID b3454243f08bde3274cba06b38271af11f5c56bf)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/orbd (build ID 0f12745710967406e74fd31cd8480647389a06db)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/pack200 (build ID 5ab9b088846f9c89d2befa6a9b7656366403b342)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/policytool (build ID f4e39bd8d13ec3d53a9de3d263a3439fe3965405)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/rmid (build ID 49ea83990dc062cbc41537784f23b0747ccdadad)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/rmiregistry (build ID 2bdab88b5bcd6447b7d21e7d90e31099db650d70)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/servertool (build ID 467f80841e56db023e500f6092b1f07f72db5ad5)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/tnameserv (build ID 41503a865623144211028b0d5bb6e30abbec01df)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/bin/unpack200 (build ID 876006dd38f5011bfb0aa4b7a148741355dd797d)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/jli/libjli.so (build ID 8c69b76c79be97bb136a05704fa8c4b16e82484b)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libattach.so (build ID c967a819fd4f45a4187f3db392edeccb200e8e3b)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libawt.so (build ID 37dfd8464ffd2f17c5a518c5f52263f108188871)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libawt_headless.so (build ID af23579a889ffeac459030a6a5b57dbe90e3a927)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libawt_xawt.so (build ID b86dbc5fce9323aba7b7bd0266f74a63f4175a0e)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libdt_socket.so (build ID fb9097966ae44761d2d83b209f5ed961f0d766a9)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libfontmanager.so (build ID 20d11bc6c971e28ce402c1b935fa3ce81404bbb0)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libhprof.so (build ID 71abfe216fd2cd96eeb08315332d66d5c41df2c9)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libinstrument.so (build ID 9686733d2d0891b44f598a530f9db081541e6c82)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libj2gss.so (build ID c20b4695e9a4b5f1de501e42bb06bb0321b1e645)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libj2pcsc.so (build ID be1ef1ba08b2dbce31fd3439fd0ba844240411db)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libj2pkcs11.so (build ID 49dee0327b98ec9a77cc6d471d4dffa572e99bea)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjaas_unix.so (build ID a5840332cd43433163f6a47cf7b07cbe8c632341)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjava.so (build ID 1a57c5a0605b1079d40080cd74c22da88e1aee30)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjava_crw_demo.so (build ID eb0c30275b93ad018e1693633a57d0ef0a9f5097)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjawt.so (build ID b27542ff3c2f11bca4c52d1fa7ba056e6c0ceaef)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjdwp.so (build ID 976a1db1a451dcd37062088efcbfa6823efaf2ad)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjpeg.so (build ID 9320ab8a27ad285ef980dff7bf4ef0e7a354ea2f)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjsdt.so (build ID b76f0dff953406f204c223660bf7b50339dfcf80)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjsig.so (build ID 28fa59ac148e733dafdecc97dbbe2aafdabd1064)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjsound.so (build ID 0daaeb81b681b0382ff4ef3e477e438bc4d22795)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libjsoundalsa.so (build ID 4a2e3b0c014d608dc25df1f42e08156590fffe0d)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/liblcms.so (build ID 90d3f10bbdc261804d668272bf8907f6383cb1b1)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libmanagement.so (build ID 509b945e84a77fcc266e1a336d7003311a81343e)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libmlib_image.so (build ID 605588d4d9a2cde2473418c6177c3f0f767fce73)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libnet.so (build ID fb8900aaf2f57a2d8fe82fa11566904eb89b3a0b)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libnio.so (build ID 907b13870bee7fd5fa669ccba24c411b8d4d2943)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libnpt.so (build ID 72e535cfbffe5cd20b4f5ff9747c20fb086384c6)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libsaproc.so (build ID 8db5fe7473b4afd17e0e53c1b7239f8677095523)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libsctp.so (build ID d0903b4039dddba24688e677ed9eba7b55fc5c32)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libsplashscreen.so (build ID 7e3caa38eebfbc96e40d64ea1b178b83ed916d53)
separating debug info from /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/lib/openjdk/jre/lib/amd64/libsunec.so (build ID dc7b7e885308097ae787dedc7fd7e8b848ac2941)
...
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/rmic (build ID c3a82db9848b6a4630a3881daf026230c85b9842)
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/schemagen (build ID 9c1d6f24a7daf3d8b278c93a36ba4aa5bb8a01ec)
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/serialver (build ID f6ed9e1f64cff3a0ac01f5aa9c7f8c0c7473276d)
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/wsgen (build ID c608d01e8d7b3873a7efbe6baa86a26930bf950a)
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/wsimport (build ID d6bf3e4b64c6ea97652cfdc527496f7b9fcc0aee)
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/xjc (build ID 1e9796366b9c550320fb388c91bad42aab319e85)
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/lib/amd64/jli/libjli.so (build ID 8c69b76c79be97bb136a05704fa8c4b16e82484b)
separate-debug-info: warning: multiple files with build id 8c69b76c79be97bb136a05704fa8c4b16e82484b found, overwriting
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/lib/amd64/libjawt.so (build ID b27542ff3c2f11bca4c52d1fa7ba056e6c0ceaef)
separate-debug-info: warning: multiple files with build id b27542ff3c2f11bca4c52d1fa7ba056e6c0ceaef found, overwriting
separating debug info from /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/lib/jexec (build ID 2b743e33f0dcba643c3e4f09f2a9f9bf66dd32a5)
separate-debug-info: warning: multiple files with build id 2b743e33f0dcba643c3e4f09f2a9f9bf66dd32a5 found, overwriting
shrinking RPATHs of ELF executables and libraries in /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/appletviewer
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/extcheck
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/idlj
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jar
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jarsigner
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/javadoc
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/javac
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/javah
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jdeps
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/javap
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jconsole
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jdb
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jfr
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jhat
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jinfo
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jps
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jmap
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jrunscript
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jsadebugd
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/hsdb
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/clhsdb
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jstack
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jstat
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jstatd
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/native2ascii
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/rmic
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/schemagen
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/serialver
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/xjc
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/wsgen
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/wsimport
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/jcmd
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/bin/java
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/lib/amd64/jli/libjli.so
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/lib/amd64/libjawt.so
shrinking /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/lib/jexec
checking for references to /build/ in /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06...
patching script interpreter paths in /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06
stripping (with command strip and flags -S -p) in  /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/bin
patchelf: not an ELF executable
patchelf: not an ELF executable
patchelf: not an ELF executable
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/c1/7ea9997c6095bc6abd322720c9a8c90f824b1c.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/9c/e9ab8c0666f56a87f1b820315fd79559be8755.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/9c/1d6f24a7daf3d8b278c93a36ba4aa5bb8a01ec.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/b3/454243f08bde3274cba06b38271af11f5c56bf.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/0f/12745710967406e74fd31cd8480647389a06db.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/5a/b9b088846f9c89d2befa6a9b7656366403b342.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/f4/e39bd8d13ec3d53a9de3d263a3439fe3965405.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/49/ea83990dc062cbc41537784f23b0747ccdadad.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/49/dee0327b98ec9a77cc6d471d4dffa572e99bea.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/2b/dab88b5bcd6447b7d21e7d90e31099db650d70.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/2b/743e33f0dcba643c3e4f09f2a9f9bf66dd32a5.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/46/7f80841e56db023e500f6092b1f07f72db5ad5.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/41/503a865623144211028b0d5bb6e30abbec01df.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/87/6006dd38f5011bfb0aa4b7a148741355dd797d.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/8c/69b76c79be97bb136a05704fa8c4b16e82484b.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/c9/67a819fd4f45a4187f3db392edeccb200e8e3b.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/37/dfd8464ffd2f17c5a518c5f52263f108188871.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/af/23579a889ffeac459030a6a5b57dbe90e3a927.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/b8/6dbc5fce9323aba7b7bd0266f74a63f4175a0e.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/fb/9097966ae44761d2d83b209f5ed961f0d766a9.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/fb/8900aaf2f57a2d8fe82fa11566904eb89b3a0b.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/20/d11bc6c971e28ce402c1b935fa3ce81404bbb0.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/71/abfe216fd2cd96eeb08315332d66d5c41df2c9.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/71/ddf9af8a5cc9d94e34945d09e4d37dfbf6c381.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/96/86733d2d0891b44f598a530f9db081541e6c82.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/c2/0b4695e9a4b5f1de501e42bb06bb0321b1e645.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/be/1ef1ba08b2dbce31fd3439fd0ba844240411db.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/a5/840332cd43433163f6a47cf7b07cbe8c632341.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/1a/57c5a0605b1079d40080cd74c22da88e1aee30.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/eb/0c30275b93ad018e1693633a57d0ef0a9f5097.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/eb/0b363a65f4ce17fe75612d28c2469bee22ef7b.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/b2/7542ff3c2f11bca4c52d1fa7ba056e6c0ceaef.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/97/6a1db1a451dcd37062088efcbfa6823efaf2ad.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/93/20ab8a27ad285ef980dff7bf4ef0e7a354ea2f.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/b7/6f0dff953406f204c223660bf7b50339dfcf80.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/28/fa59ac148e733dafdecc97dbbe2aafdabd1064.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/28/35db1bb40cbf79073685c573da59d9d01a86ef.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/0d/aaeb81b681b0382ff4ef3e477e438bc4d22795.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/4a/2e3b0c014d608dc25df1f42e08156590fffe0d.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/90/d3f10bbdc261804d668272bf8907f6383cb1b1.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/90/7b13870bee7fd5fa669ccba24c411b8d4d2943.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/50/9b945e84a77fcc266e1a336d7003311a81343e.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/60/5588d4d9a2cde2473418c6177c3f0f767fce73.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/72/e535cfbffe5cd20b4f5ff9747c20fb086384c6.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/72/96d05dd6f9ca64ab7daf04f8160b26259d6cd1.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/8d/b5fe7473b4afd17e0e53c1b7239f8677095523.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/d0/903b4039dddba24688e677ed9eba7b55fc5c32.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/7e/3caa38eebfbc96e40d64ea1b178b83ed916d53.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/dc/7b7e885308097ae787dedc7fd7e8b848ac2941.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/3b/4957164923d3195ce617d24e8750d620329738.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/fa/5f5433597fcab4f29471d40619f3f0dc2b4a82.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/6c/21b8badd214ae72561207e33ebaa7e7a16f430.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/19/7bc9f227f38cdf455ea80eae3a12a2774445fd.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/ac/56fe9d2a16015ca35bad8559da2cc21b71e2e3.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/27/92487e3f7cd4d094f8cd6ad49f2e20a02b0c17.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/17/d33f716f714ce1078a63e549aae99a21964fd0.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/03/8830de69b5129a3385e7bd7abdeff14db11232.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/f5/f727111b9919172ce25da54ce8b1148febbcbc.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/ae/c01a785f5e738ec617c585d2b22f7180e3f1df.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/f0/81169922c16d113754200b866df944f0ce8867.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/e2/666ed77353ca9307da7530f91e46944db51288.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/05/66f7e7e8b629a046cc6cc6682b35a1ab279ab3.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/01/f1cd719eb6a5abf15a012a18b8d548e36e223d.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/bb/f39b52813a1953627ff9eecee7a5058d963847.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/3e/d596fd6de41a647bb25234277e99037bd2f09e.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/d4/ac09922a287816490bd0005fb735aeec5f1563.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/7d/b5a09e2cd7090700063db64ad5bead0b0428b7.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/6f/5b1c4ea686fda74993e6dd0ad0831a984da403.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/c7/48f62e860f686b6f84b6591c8c4e33bd48868b.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/b6/2fd5ae314ec9de551f44176ed01e3ae53af921.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/a6/2cefbd5aff64c72c7b0d774da09070d8e2b97f.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/5f/32590652b00268392794f0149353db95595bcd.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/d2/c71b7f62bbb6fd24c0e60ae32a22162c6f8b65.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/d5/0710fa4a891f9b2b420ba672008e4a5721df19.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/ed/d4b09f3a8728c76d1fc49c282cb2267b4c377f.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/c3/a82db9848b6a4630a3881daf026230c85b9842.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/f6/ed9e1f64cff3a0ac01f5aa9c7f8c0c7473276d.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/c6/08d01e8d7b3873a7efbe6baa86a26930bf950a.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/d6/bf3e4b64c6ea97652cfdc527496f7b9fcc0aee.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/.build-id/1e/9796366b9c550320fb388c91bad42aab319e85.sourceoverlay to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jjs to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/keytool to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/orbd to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/pack200 to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/policytool to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/rmid to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/rmiregistry to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/servertool to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/tnameserv to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/unpack200 to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libattach.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libawt.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libawt_headless.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libawt_xawt.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libdt_socket.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libfontmanager.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libhprof.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libinstrument.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libj2gss.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libj2pcsc.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libj2pkcs11.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjaas_unix.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjava.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjava_crw_demo.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjdwp.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjpeg.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjsdt.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjsig.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjsound.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjsoundalsa.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/liblcms.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libmanagement.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libmlib_image.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libnet.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libnio.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libnpt.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libsaproc.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libsctp.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libsplashscreen.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libsunec.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libunpack.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libverify.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libzip.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjvm.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/appletviewer to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/clhsdb to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/extcheck to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/hsdb to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/idlj to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jar to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jarsigner to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/java to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/javac to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/javadoc to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/javah to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/javap to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jcmd to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jconsole to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jdb to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jdeps to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jfr to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jhat to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jinfo to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jmap to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jps to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jrunscript to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jsadebugd to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jstack to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jstat to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jstatd to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/native2ascii to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/rmic to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/schemagen to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/serialver to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/wsgen to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/wsimport to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/xjc to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjli.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/libjawt.so to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug/lib/debug/jexec to be relative to /nix/store/v0agm1lgm0fs2ibag5w779y46gz3rjj5-openjdk-8u442-b06-debug
rewriting symlink /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre/bin to be relative to /nix/store/9frc2k5cskpwlswb2nfz8gls31g9bwbl-openjdk-8u442-b06-jre
rewriting symlink /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/include/jawt_md.h to be relative to /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06
rewriting symlink /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/lib/openjdk/include/jni_md.h to be relative to /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06
rewriting symlink /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/share/man to be relative to /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06
rewriting symlink /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/include to be relative to /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06
rewriting symlink /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06/bin to be relative to /nix/store/2m5capr64q54sh7skd804g0vvm80bprg-openjdk-8u442-b06
error: cycle detected in build of '/nix/store/pih5qinxqs3wbs2x8wjrnr39h8hp8yg2-openjdk-8u442-b06.drv' in the references of output 'jre' from output 'out'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers

@edwtjo @Infinidoge 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425402
