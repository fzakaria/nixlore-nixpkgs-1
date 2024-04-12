From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rawrr: make mono available
Date: Fri, 12 Apr 2024 15:58:44 +0000
Message-ID: <303458.c2052033753@nixpkgs.nixlore.dev>
In-Reply-To: <303458@nixpkgs.nixlore.dev>
References: <303458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303458#issuecomment-2052033753
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, indeed installing the DLLs works, and then restarting a session and loading the package:

```
> library(rawrr)
Attempting to build 'rawrr.exe', one time setup ...
'rawrr.exe' successfully built in 
'/home/cbrunos/.cache/R/rawrr/rawrrassembly/rawrr.exe'.
The build report should have been saved in
'/home/cbrunos/.cache/R/rawrr/rawrrassembly/rawrr_build.log.ebb91d3f35b0'.
Package 'rawrr' version 1.10.2 using
RawFileReader reading tool. Copyright © 2016 by Thermo Fisher Scientific, Inc. All rights reserved.
```

LGTM!
