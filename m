From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 07 Apr 2025 20:13:02 +0000
Message-ID: <387022.c2784515742@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2784515742
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're rewriting the list enabledproviders, not appending to it. Thus when you set [ "amazon" ] you disable required providers. Probably we need separate lists to avoid users' confusion.
