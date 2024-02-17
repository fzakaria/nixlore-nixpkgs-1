From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Sat, 17 Feb 2024 17:19:23 +0000
Message-ID: <283285.c1950260995@nixpkgs.nixlore.dev>
In-Reply-To: <283285@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#issuecomment-1950260995
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, here are the files. Please note that "xxx" in the file name changes when your "hostname" changes. My first attempt to copy
from Windows failed because the hostnames were different. I can't remember the error exactly but I think CRD complained that
"host#xxx.json" is invalid. When I change hostname to that of Windows, it asks for "host#yyy.json"

host#xxx.settings.json:
{"host_id":"xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx","xmpp_login":"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx@chromoting.gserviceaccount.com"}

host#xxx.json:
{"host_id":"xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx","host_name":"tokyo","host_owner":"xxx@mail.com","host_secret_hash":"...(short)...=",
"oauth_refresh_token":"...(long)...=","xmpp_login":"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx@chromoting.gserviceaccount.com"}
