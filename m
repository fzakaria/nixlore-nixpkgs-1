From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 24 Mar 2025 17:58:40 +0000
Message-ID: <387022.c2748982743@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2748982743
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm working on a version where I don't do any `doCheck = false`. Additionally I will work on getting the base providers working.

Some tests in the dependencies require no warnings to be present and considering outdated version it's not possible. And I'm still not sure whether these providers aren't available: they're listed in the providers section of AF web UI and there is no option to not install them as far as I can see. I bet there is some problem in communicating between nix and the python build backend AF uses and the providers are actually there.

BTW are you winning this battle? If so I can stop my work then :)
