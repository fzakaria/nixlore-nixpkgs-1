From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Thu, 13 Mar 2025 19:14:14 +0000
Message-ID: <387022.c2722442388@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2722442388
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I had similar difficulty. I've resorted to a really horrible packaging in a flake that sets `doCheck = false` for many dependencies since I just need type checking for now.
