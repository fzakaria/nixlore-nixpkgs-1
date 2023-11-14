From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connexion: 2.14.2 -> 3.0.1
Date: Tue, 14 Nov 2023 21:05:08 +0000
Message-ID: <262544.c1811305193@nixpkgs.nixlore.dev>
In-Reply-To: <262544@nixpkgs.nixlore.dev>
References: <262544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262544#issuecomment-1811305193
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this and I think apache-airflow is hitting https://github.com/apache/airflow/issues/35234 which doesn't yet have a fix
```
  File "/nix/store/x6dp50lbvz2b1av3rrvam5iyc5nlmwg5-python3.11-apache-airflow-2.7.1/lib/python3.11/site-packages/airflow/migrations/versions/0074_2_0_0_resource_based_permissions.py", line 30, in <module>
    from airflow.www.app import cached_app
  File "/nix/store/x6dp50lbvz2b1av3rrvam5iyc5nlmwg5-python3.11-apache-airflow-2.7.1/lib/python3.11/site-packages/airflow/www/app.py", line 50, in <module>
    from airflow.www.extensions.init_views import (
  File "/nix/store/x6dp50lbvz2b1av3rrvam5iyc5nlmwg5-python3.11-apache-airflow-2.7.1/lib/python3.11/site-packages/airflow/www/extensions/init_views.py", line 25, in <module>
    from connexion.decorators.validation import RequestBodyValidator
ModuleNotFoundError: No module named 'connexion.decorators.validation'
```
