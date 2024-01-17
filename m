From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Wed, 17 Jan 2024 22:51:24 +0000
Message-ID: <271067.r1828279294@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#pullrequestreview-1828279294
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little annoyance here is that reactivation units are being start twice on stc. Once from `systemctl restart sysinit-reactivation.target` and once from `starting units ....`. I don't know how much this matter realistically, just a little imperfection IMO. I don't mind ignoring it.
