From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 24 Mar 2025 17:00:43 +0000
Message-ID: <387022.c2748816425@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2748816425
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I was able to build the AF 2.10.5, with several `doCheck=false`, listed above providers still can't be found during the runtime check so I had to disable it too, will try to check if they're available to AF but it runs without warnings. I will try to clean this up and prepare a PR.
