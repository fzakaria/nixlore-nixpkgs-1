From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scipy: attempt to fix Darwin build
Date: Sun, 30 Jun 2024 20:30:54 +0000
Message-ID: <323616.c2198736743@nixpkgs.nixlore.dev>
In-Reply-To: <323616@nixpkgs.nixlore.dev>
References: <323616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323616#issuecomment-2198736743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a transient issue, maybe the CI machine was more loaded at that point.  Scipy on linux seems OK on Hydra's last eval: https://hydra.nixos.org/eval/1807322?filter=scipy#tabs-still-succeed
