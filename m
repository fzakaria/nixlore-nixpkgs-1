From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 14:57:45 +0000
Message-ID: <413207.c2931137872@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2931137872
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build -A unibear
these 2 derivations will be built:
  /nix/store/y3sg9izycwvga7k7kllq44d8bghs6hdf-unibear-linux_x86_64-unknown-linux-gnu.drv
  /nix/store/h90dh5f99wfyql15l960sch01i2q3vw8-unibear-0.4.2.drv
these 24 paths will be fetched (0.00 MiB download, 30.34 MiB unpacked):
  /nix/store/4z22knghgj1fapxzfznh102cykpc2i22-curl-8.12.1
  /nix/store/61xn019zyyiccr40jnkr5jzx4b8ymkpx-curl-8.12.1-bin
  /nix/store/pclfkq8l6i735dv66mip358dq05wj22k-curl-8.12.1-dev
  /nix/store/b8kck9x64fkggcxi04x7zzx7frb45lq8-curl-8.12.1-man
  /nix/store/sfir8h7hag5bx9j0bhs1lmx7na3cpfhn-ed-1.21
  /nix/store/hyp4b779nh5y4m48zvvhd4y3z1gm8hd5-file-5.46
  /nix/store/w0mv8cgqp312dcnwlc6pz9v8nkjgw4lr-gnu-config-2024-01-01
  /nix/store/zzgldw3dwyhzn7sw9cyq7d7k57h0yx46-gnumake-4.4.1
  /nix/store/473bbj2wc3964gnm1h7z9rw8n93mkzi1-krb5-1.21.3
  /nix/store/ln126rywgryyg81xi16935bh88zj7fhv-krb5-1.21.3-dev
  /nix/store/2v3vfmg5dn2xfsnjn3gnznid99qvspwc-krb5-1.21.3-lib
  /nix/store/67br3zczgzrc6xi1v5hpwnwigmc50576-libssh2-1.11.1
  /nix/store/5hk1my3a9r0ayjg2q6ic7qzfqn69wamg-libssh2-1.11.1-dev
  /nix/store/99dqs4qdmdwikzfxsjkqa61fh34s695v-mirrors-list
  /nix/store/d3pl5mlka7iygsyr6sbwvrkn280w9i46-nghttp2-1.64.0
  /nix/store/5g3pjb5i32q6z5lpiw7y42c6fqcjhwf7-nghttp2-1.64.0-dev
  /nix/store/flj59i205wvj1j44abhfdj9rhkp1vill-nghttp2-1.64.0-lib
  /nix/store/wqishawqrdvv5dqqhyppbb0vi3f0g4xq-openssl-3.4.1
  /nix/store/566kaj47c287rypmrajjyn22snl974ri-openssl-3.4.1-bin
  /nix/store/pbxkhm8pwd3lpj887q4bk9059b283mb6-openssl-3.4.1-dev
  /nix/store/lf3ln60nya8xmkymabap9i7gqj60k9py-patch-2.7.6
  /nix/store/nk427kbyf9l6fpfdxb8hmrq2nlkl8nfl-patchelf-0.15.0
  /nix/store/76dr5bsqnfxzfljs3q9nwhw5ri52z7gx-stdenv-linux
  /nix/store/qjb61crwqjr60mgd75z8cfx0cmjgd1i9-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/w0mv8cgqp312dcnwlc6pz9v8nkjgw4lr-gnu-config-2024-01-01' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/sfir8h7hag5bx9j0bhs1lmx7na3cpfhn-ed-1.21' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/hyp4b779nh5y4m48zvvhd4y3z1gm8hd5-file-5.46' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/zzgldw3dwyhzn7sw9cyq7d7k57h0yx46-gnumake-4.4.1' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/99dqs4qdmdwikzfxsjkqa61fh34s695v-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/nk427kbyf9l6fpfdxb8hmrq2nlkl8nfl-patchelf-0.15.0' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/b8kck9x64fkggcxi04x7zzx7frb45lq8-curl-8.12.1-man' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/d3pl5mlka7iygsyr6sbwvrkn280w9i46-nghttp2-1.64.0' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/flj59i205wvj1j44abhfdj9rhkp1vill-nghttp2-1.64.0-lib' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/wqishawqrdvv5dqqhyppbb0vi3f0g4xq-openssl-3.4.1' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/qjb61crwqjr60mgd75z8cfx0cmjgd1i9-update-autotools-gnu-config-scripts-hook' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/lf3ln60nya8xmkymabap9i7gqj60k9py-patch-2.7.6' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/5g3pjb5i32q6z5lpiw7y42c6fqcjhwf7-nghttp2-1.64.0-dev' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/2v3vfmg5dn2xfsnjn3gnznid99qvspwc-krb5-1.21.3-lib' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/67br3zczgzrc6xi1v5hpwnwigmc50576-libssh2-1.11.1' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/566kaj47c287rypmrajjyn22snl974ri-openssl-3.4.1-bin' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/76dr5bsqnfxzfljs3q9nwhw5ri52z7gx-stdenv-linux' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/4z22knghgj1fapxzfznh102cykpc2i22-curl-8.12.1' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/473bbj2wc3964gnm1h7z9rw8n93mkzi1-krb5-1.21.3' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/pbxkhm8pwd3lpj887q4bk9059b283mb6-openssl-3.4.1-dev' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/ln126rywgryyg81xi16935bh88zj7fhv-krb5-1.21.3-dev' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/61xn019zyyiccr40jnkr5jzx4b8ymkpx-curl-8.12.1-bin' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/5hk1my3a9r0ayjg2q6ic7qzfqn69wamg-libssh2-1.11.1-dev' from 'https://nixcache.christophhollizeck.dev'...
copying path '/nix/store/pclfkq8l6i735dv66mip358dq05wj22k-curl-8.12.1-dev' from 'https://nixcache.christophhollizeck.dev'...
building '/nix/store/y3sg9izycwvga7k7kllq44d8bghs6hdf-unibear-linux_x86_64-unknown-linux-gnu.drv'...

trying https://github.com/kamilmac/unibear/releases/download/v0.4.2/unibear-linux_x86_64-unknown-linux-gnu
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  111M  100  111M    0     0  23.7M      0  0:00:04  0:00:04 --:--:-- 29.0M
building '/nix/store/h90dh5f99wfyql15l960sch01i2q3vw8-unibear-0.4.2.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/zrkmrh60k4aqj3zmw3nb15a6nvhx1vfx-unibear-0.4.2
shrinking /nix/store/zrkmrh60k4aqj3zmw3nb15a6nvhx1vfx-unibear-0.4.2/bin/unibear
checking for references to /build/ in /nix/store/zrkmrh60k4aqj3zmw3nb15a6nvhx1vfx-unibear-0.4.2...
patching script interpreter paths in /nix/store/zrkmrh60k4aqj3zmw3nb15a6nvhx1vfx-unibear-0.4.2
/nix/store/zrkmrh60k4aqj3zmw3nb15a6nvhx1vfx-unibear-0.4.2
❯ ./result/bin/unibear 
Failed to load config from /home/cholli/.config/unibear/config.json: No such file or directory (os error 2): readfile '/home/cholli/.config/unibear/config.json'. Using default config.
```

I am very confused for me it just works out of the box

![image](https://github.com/user-attachments/assets/5b08b96c-9deb-47a8-b37b-0cf303e65570)
