From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`nixos-rebuild_=E2=80=93use-remote-sudo`_prompts_me_for_a_p?= =?utf-8?q?assword_3_times?=
Date: Sun, 27 Jul 2025 22:47:19 +0000
Message-ID: <355746.c3124771709@nixpkgs.nixlore.dev>
In-Reply-To: <355746@nixpkgs.nixlore.dev>
References: <355746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355746#issuecomment-3124771709
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant. Seems creating a separate wheel user without password but with SSH key auth the most convinient option.
https://discourse.nixos.org/t/how-to-properly-deploy-to-remote/56227
`users.deploy.hashedPassword = "*";`
