From: "mikunimaru" <mikunimaru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Wed, 09 Oct 2024 21:02:04 +0000
Message-ID: <346680.c2403423160@nixpkgs.nixlore.dev>
In-Reply-To: <346680@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#issuecomment-2403423160
X-GitHub-Login: mikunimaru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think neither fcitx5-mozc nor fcitx5-mozc-ut use the UT dictionary. 
Is it confirmed to work?
In the PKGBUILD, fcitx5-mozc-ut depends on the original mozc, so I think this means that even if you change mozc to mozc-ut, it has nothing to do with the dictionary.
I apologize if it was just a misunderstanding.
