From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: init at 2.12.1
Date: Tue, 29 Oct 2024 12:52:22 +0000
Message-ID: <285832.c2444128831@nixpkgs.nixlore.dev>
In-Reply-To: <285832@nixpkgs.nixlore.dev>
References: <285832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285832#issuecomment-2444128831
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
error: builder for '/nix/store/f1nxh28lkfqwf3hmwv9vcg6r3csc9ggy-reaper-sws-extension-2.12.1.drv' failed with exit code 1;
       last 10 log lines:
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at CMakeLists.txt:44 (message):
       >   reaper_plugin_functions.h cannot be found in /build/source/vendor.
       >
       >   Generate it using the following REAPER action: [developer] Write C++ API
       >   functions header.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/f1nxh28lkfqwf3hmwv9vcg6r3csc9ggy-reaper-sws-extension-2.12.1.drv'.
```
