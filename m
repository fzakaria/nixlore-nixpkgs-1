From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 4.3.0 -> 4.3.1
Date: Thu, 23 Nov 2023 10:37:16 +0000
Message-ID: <269366.r1746163644@nixpkgs.nixlore.dev>
In-Reply-To: <269366@nixpkgs.nixlore.dev>
References: <269366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269366#pullrequestreview-1746163644
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog:

> Version 4.3.1 - Nov 2023
> 
>   - Patch fix needed for modify and delete keyword functions to fully
>     conform with v4.3.0 long string keyword read/write enhancements. 

Built gnuastro and tested some keyword manipulation (add/delete string keywords) on a Fedora 38 system.

Looks good to me.

Reviewed-by: xbreak <xbreak@users.noreply.github.com>
