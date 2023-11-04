From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neoss: init at 1.1.8
Date: Sat, 04 Nov 2023 05:58:05 +0000
Message-ID: <265373.c1793353989@nixpkgs.nixlore.dev>
In-Reply-To: <265373@nixpkgs.nixlore.dev>
References: <265373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265373#issuecomment-1793353989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also how is this meant to be configured? I get the following when running:
>
> ```
> $ result/bin/neoss
> id: ‘100’: no such user
> id: ‘100’: no such user
> Error: Command failed: id -nu 100
> id: ‘100’: no such user
> 
>     at checkExecSyncError (node:child_process:890:11)
>     at execSync (node:child_process:962:15)
>     at /nix/store/8vzvnv0zwn3qc3h25inq313hh5sapm6v-neoss-1.1.8/lib/node_modules/neoss/build/utils/users.js:83:50
>     at Generator.next (<anonymous>)
>     at /nix/store/8vzvnv0zwn3qc3h25inq313hh5sapm6v-neoss-1.1.8/lib/node_modules/neoss/build/utils/users.js:8:71
>     at new Promise (<anonymous>)
>     at __awaiter (/nix/store/8vzvnv0zwn3qc3h25inq313hh5sapm6v-neoss-1.1.8/lib/node_modules/neoss/build/utils/users.js:4:12)
>     at getUserData (/nix/store/8vzvnv0zwn3qc3h25inq313hh5sapm6v-neoss-1.1.8/lib/node_modules/neoss/build/utils/users.js:72:12)
>     at /nix/store/8vzvnv0zwn3qc3h25inq313hh5sapm6v-neoss-1.1.8/lib/node_modules/neoss/build/utils/getStats.js:53:58
> ```
Which operating system are you running on?  This works fine under Linux
