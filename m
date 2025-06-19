From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Thu, 19 Jun 2025 16:15:45 +0000
Message-ID: <283430.c2988618816@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2988618816
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smkuehnhold does this snippet help packing a nuget at all? Sorry I can't test it right now, but about two years ago this made my packaging work.

```nix
  dotnetPackFlags = [
     "-p:TargetsForTfmSpecificContentInPackage="
  ];
```
