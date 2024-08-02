From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vapoursynth-havsfunc
Date: Fri, 02 Aug 2024 14:35:22 +0000
Message-ID: <331513.c2265540692@nixpkgs.nixlore.dev>
In-Reply-To: <331513@nixpkgs.nixlore.dev>
References: <331513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331513#issuecomment-2265540692
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @TRPB, started working on it! The deps tree is quite deep:

```
- havsfunc
  └ vsdenoise
     ├ vsaa
     │ └ vskernels
     │   └ vstools
     │     └ stgpytools
     └ vsrgtools
       └ vspyplugin
         └ vsexprtools
```
