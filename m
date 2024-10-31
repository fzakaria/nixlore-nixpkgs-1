From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shaka-packager: 3.2.0 -> 3.3.0
Date: Thu, 31 Oct 2024 08:59:47 +0000
Message-ID: <351014.c2449359669@nixpkgs.nixlore.dev>
In-Reply-To: <351014@nixpkgs.nixlore.dev>
References: <351014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351014#issuecomment-2449359669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was trying to find any docs that clear up why this should be avoided, as there are over 20 thousand packages that follow the same pattern, even some by you. Care to elaborate and maybe we can add that elaboration to nixpkgs docs? Also that should be a treewide cleanup if it becomes recommended practice.

I could not find an exact statement that officially discourages it.
I think that people tend to remove any occurrence of the `with XXX;` pattern as in certain cases it can behave counter-intuitively.

I have been removing those as I come across them. I am not aware of any tree-wide initiative to do so.
Feel free to ignore this suggestion ofc.
