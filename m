From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 11:23:59 +0000
Message-ID: <269518.c2020167103@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2020167103
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a NixOS module in a new commit (untested), however I am not really happy with this current solution, as there are now 2 modules for the (almost) same program (`mouse-actions` and `mouse-actions-gui`).
It might be better to have a `programs.mouse-actions.package` attribute, which can be set to `mouse-actions-gui`. (Or maybe that should be the default, and you could supply use the non-gui version)
