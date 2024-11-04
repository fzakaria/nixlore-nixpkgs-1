From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Mon, 04 Nov 2024 12:18:18 +0000
Message-ID: <330567.c2454569463@nixpkgs.nixlore.dev>
In-Reply-To: <330567@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#issuecomment-2454569463
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg evaluator needs to be fitted with more ram to accommodate the larger release set, and may even have to add more workers, considering we already have a [rising eval queue problem](https://ofborg.org/prometheus/graph?g0.expr=ofborg_queue_evaluator_waiting&g0.tab=0&g0.display_mode=lines&g0.show_exemplars=0&g0.range_input=2w)
![image](https://github.com/user-attachments/assets/6ccb17f4-324a-4c46-82dd-774bb4726050)
