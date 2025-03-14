From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Fri, 14 Mar 2025 11:16:07 +0000
Message-ID: <387022.c2724368182@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2724368182
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the above-mentioned issue locally and created a [PR upstream](https://github.com/abersheeran/baize/pull/74) but yes, AF2 relies on too many outdated packages and I doubt someone will ever run it outside of the container and even less people with `nixpkgs`. I believe it's reasonable to wait until the release of Airflow 3 which should be [early this year](https://github.com/apache/airflow/discussions/42610)
