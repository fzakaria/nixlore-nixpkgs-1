From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.4.1 -> 9.5.0
Date: Tue, 22 Oct 2024 11:33:43 +0000
Message-ID: <342101.c2429035470@nixpkgs.nixlore.dev>
In-Reply-To: <342101@nixpkgs.nixlore.dev>
References: <342101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342101#issuecomment-2429035470
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gdal is failing again...

```
        at Main.main(main.java:4)
error: builder for '/nix/store/qbwd40prkzshdzq1lp73yhf1kba3v72d-gdal-java-bindings.drv' failed with exit code 1;
       last 6 log lines:
       > Native library load failed.
       > java.lang.UnsatisfiedLinkError: /nix/store/gh9zx4cvs3iwmp74b4ih7bk5d0kbwyic-gdal-3.9.2/lib/jni/libgdalalljni.so: /nix/store/24y1jx4sdkqqg4skiq2zxy6rvhc9ynfv-libspatialite-5.1.0/lib/libspatialite.so.8: undefined symbol: xmlNanoHTTPCleanup, version LIBXML2_2.4.30
       > Exception in thread "main" java.lang.UnsatisfiedLinkError: 'void org.gdal.gdal.gdalJNI.AllRegister()'
       >   at org.gdal.gdal.gdalJNI.AllRegister(Native Method)
       >    at org.gdal.gdal.gdal.AllRegister(gdal.java:719)
       >       at Main.main(main.java:4)
       For full logs, run 'nix-store -l /nix/store/qbwd40prkzshdzq1lp73yhf1kba3v72d-gdal-java-bindings.drv'.
```

Related to https://github.com/NixOS/nixpkgs/pull/347724
