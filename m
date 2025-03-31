From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 31 Mar 2025 15:25:00 +0000
Message-ID: <387022.c2766589600@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2766589600
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collinarnett I've managed to build the AF 3.0b4 with necessary providers, it's not fully functional as some additional providers are needed for some operations and their requirements are hard to handle. Basically I created a function to install the providers from airflow src and passed them to build inputs. I tried to do the same with AF 2.10.5 but these providers don't have pyproject nor setup.py and I stuck.
