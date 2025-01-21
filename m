From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Tue, 21 Jan 2025 23:18:31 +0000
Message-ID: <375175.c2605937274@nixpkgs.nixlore.dev>
In-Reply-To: <375175@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#issuecomment-2605937274
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the following failure on darwin:
```
The following tests FAILED:
         30 - mullapudi2016_reorder (Failed)                    autoschedulers_cpu mullapudi2016 multithreaded
Errors while running CTest
FAILED: CMakeFiles/test.util
```

Are you building with the sandbox enabled ?
