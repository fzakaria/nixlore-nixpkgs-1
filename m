From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 28 Jul 2025 13:35:51 +0000
Message-ID: <387022.c3127281158@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-3127281158
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved merge conflict on my PR and rebased on fresh master, @collinarnett @kuflierl if you're interested in keeping Airflow more fresh in nixpkgs, please review it and add 👍.

2.11 is available upstream though they started to unify the code with 3.x and it requires significant change of the package, I will try to package both 2.11 and latest 3.x but I'd like 2.10.5 to be merged so that I needn't update it once more.
