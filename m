From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Mon, 20 May 2024 09:51:49 +0000
Message-ID: <290458.c2120094672@nixpkgs.nixlore.dev>
In-Reply-To: <290458@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#issuecomment-2120094672
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you test this package? Getting no error but no output either when trying to run a test.
> 
> ```
> $ result/bin/furmark --p1080
> MESA-INTEL: warning: cannot initialize blitter engine
> ```

You want to run the gui, but if you want to test cli
`furmark --demo furmark-gl`
`furmark --demo furmark-vk`
