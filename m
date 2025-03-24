From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 24 Mar 2025 18:09:31 +0000
Message-ID: <387022.c2749009604@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2749009604
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW are you winning this battle? If so I can stop my work then :)

No I am not. I'm still working on figuring out `flask-login`. My current strategy is looking at the [airflow constraints file](https://raw.githubusercontent.com/apache/airflow/constraints-2.10.5/constraints-3.12.txt) and picking the revisions of nixpkgs with compatible versions and copying out bits to allow the derivations to build and test. Even if I have to do 500 overrides ultimately I think it would be beneficial since we would then be compatible with upstream's method of installation.
