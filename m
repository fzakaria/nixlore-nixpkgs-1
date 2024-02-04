From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundkonverter: add meta.homepage
Date: Sun, 04 Feb 2024 02:55:03 +0000
Message-ID: <286198.r1861247141@nixpkgs.nixlore.dev>
In-Reply-To: <286198@nixpkgs.nixlore.dev>
References: <286198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286198#pullrequestreview-1861247141
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm mostly okay with this, the question is whether adding this still makes sense for the medium term:
If you open the link you've provided you can see that the upstream project has been archived for now.
Fortunately, @CarlSchwan has taken up the work of moving this towards KF6. The question now is which repo's gonna be the upstream once that port has landed, I doubt it will still be the dfaust one. https://github.com/CarlSchwan/soundkonverter/pull/1

But for now, the homepage you've provided is the correct one for the package built by that derivation. So feel free to add this if you think it makes sense, I don't really care this time. =)

Reviewed-by: schmittlauch <schmittlauch@users.noreply.github.com>
