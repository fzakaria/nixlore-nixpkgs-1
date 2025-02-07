From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: change alias to throw to avoid confusion
Date: Fri, 07 Feb 2025 14:49:33 +0000
Message-ID: <380102.c2643148696@nixpkgs.nixlore.dev>
In-Reply-To: <380102@nixpkgs.nixlore.dev>
References: <380102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380102#issuecomment-2643148696
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How long do you propose keeping that throw? For some short time that seems sensible to me. That way unstable Users would be notified. But i currently think the next stable release should come with an bird alias which points to the latest version.

I don't think it would be too much of an issue anyway and that it's reasonable to break and change somthing like that for people uprading from one stable release to the next since that won't be happening automatically and people will look closer wheter everything still works and ideally even read the Release Notes where we could make it more clear that the alias was changed. :sweat_smile: :see_no_evil:
