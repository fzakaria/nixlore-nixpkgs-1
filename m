From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init buildNimSbom, update nim_lk, init preserves-nim
Date: Fri, 13 Dec 2024 09:24:00 +0000
Message-ID: <355877.rc1883620509@nixpkgs.nixlore.dev>
In-Reply-To: <355877.patch.33fb362061a9@nixpkgs.nixlore.dev>
References: <355877@nixpkgs.nixlore.dev> <355877.patch.33fb362061a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355877#discussion_r1883620509
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3223,15 +3223,24 @@
>    "manifest-file-via-maven-plugin": [
>      "index.html#manifest-file-via-maven-plugin"
>    ],
> -  "nim": [

This File is for backwards stability of urls. Since you changed the heading id people having the old ref should be redirected. But you removed the id entirely. 
This breaks their old links.
