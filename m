From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Sat, 10 Aug 2024 02:04:54 +0000
Message-ID: <333058.c2278938941@nixpkgs.nixlore.dev>
In-Reply-To: <333058@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#issuecomment-2278938941
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no failures related to this PR.

Result of `nixpkgs-review pr 333058` at a8db7f69 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- conkeyscan

  29 packages built successfully:

- aws-adfs (python312Packages.aws-adfs)
- barbicanclient (python311Packages.python-barbicanclient)
- glanceclient (python311Packages.python-glanceclient)
- heatclient (python311Packages.python-heatclient)
- ironicclient (python311Packages.python-ironicclient)
- manilaclient (python311Packages.python-manilaclient)
- nagstamon
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- python311Packages.atlassian-python-api
- python311Packages.aws-adfs
- python311Packages.exchangelib
- python311Packages.keystoneauth1
- python311Packages.krb5
- python311Packages.openstacksdk
- python311Packages.openstacksdk.man
- python311Packages.osc-lib
- python311Packages.python-cinderclient
- python311Packages.python-designateclient
- python311Packages.python-keystoneclient
- python311Packages.python-novaclient
- swiftclient (python311Packages.python-swiftclient)
- python311Packages.requests-kerberos
- python311Packages.trino-python-client
- python312Packages.atlassian-python-api
- python312Packages.exchangelib
- python312Packages.krb5
- python312Packages.requests-kerberos
- python312Packages.trino-python-client

--------

Result of `nixpkgs-review pr 333058` at a8db7f69 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  30 packages failed to build:

- aws-adfs (python312Packages.aws-adfs)
- barbicanclient (python311Packages.python-barbicanclient)
- conkeyscan
- glanceclient (python311Packages.python-glanceclient)
- heatclient (python311Packages.python-heatclient)
- ironicclient (python311Packages.python-ironicclient)
- manilaclient (python311Packages.python-manilaclient)
- nagstamon
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- python311Packages.atlassian-python-api
- python311Packages.aws-adfs
- python311Packages.exchangelib
- python311Packages.keystoneauth1
- python311Packages.krb5 <https://gist.github.com/natsukium/660a4ad7c5c0499e24826b869abd1036>
- python311Packages.openstacksdk
- python311Packages.openstacksdk.man
- python311Packages.osc-lib
- python311Packages.python-cinderclient
- python311Packages.python-designateclient
- python311Packages.python-keystoneclient
- python311Packages.python-novaclient
- swiftclient (python311Packages.python-swiftclient)
- python311Packages.requests-kerberos
- python311Packages.trino-python-client
- python312Packages.atlassian-python-api
- python312Packages.exchangelib
- python312Packages.krb5 <https://gist.github.com/natsukium/362b20b54e6577bf6fac1eaa6a397095>
- python312Packages.requests-kerberos
- python312Packages.trino-python-client

--------

Result of `nixpkgs-review pr 333058` at 21faf599 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built successfully:

- aws-adfs (python312Packages.aws-adfs)
- barbicanclient (python311Packages.python-barbicanclient)
- conkeyscan
- glanceclient (python311Packages.python-glanceclient)
- heatclient (python311Packages.python-heatclient)
- ironicclient (python311Packages.python-ironicclient)
- manilaclient (python311Packages.python-manilaclient)
- nagstamon
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- python311Packages.atlassian-python-api
- python311Packages.aws-adfs
- python311Packages.exchangelib
- python311Packages.keystoneauth1
- python311Packages.krb5
- python311Packages.openstacksdk
- python311Packages.openstacksdk.man
- python311Packages.osc-lib
- python311Packages.python-cinderclient
- python311Packages.python-designateclient
- python311Packages.python-keystoneclient
- python311Packages.python-novaclient
- swiftclient (python311Packages.python-swiftclient)
- python311Packages.requests-kerberos
- python311Packages.trino-python-client
- python312Packages.atlassian-python-api
- python312Packages.exchangelib
- python312Packages.krb5
- python312Packages.requests-kerberos
- python312Packages.trino-python-client
