From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 24 Mar 2025 18:44:43 +0000
Message-ID: <387022.c2749092517@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2749092517
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are also releasing beta tags so it might be good if we can see if it solves some of our woes.

I took a look at 3.0.0b3 and its deps were more or less the same. I believe they wait once https://github.com/dpgaspar/Flask-AppBuilder/pull/2241 will be merged which will bring support of the fresh sqlalchemy, therefore flask and other deps. BTW I suppose AF2 and AF3 will be supported simultaneously for some time, we might need a second package.
