From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.3.15 -> 0.3.16
Date: Mon, 02 Sep 2024 18:53:58 +0000
Message-ID: <338034.c2325205066@nixpkgs.nixlore.dev>
In-Reply-To: <338034@nixpkgs.nixlore.dev>
References: <338034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338034#issuecomment-2325205066
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

about the `alembic.ini` missing error from above, this can probably be worked around with the hack mentioned in the issue from above:
> I'm using pyenv, in my case I had to find alembic.ini and run open-webui serve in the same directory. find .pyenv/ -name alembic.ini .pyenv/versions/openwebui/lib/python3.11/site-packages/alembic.ini cd .pyenv/versions/openwebui/lib/python3.11/site-packages/ open-webui serve Upgrade process is initiated right on start, config table gets created, and data from config.json, where settings from connection menu are stored, is transferred into the table.

Maybe we could wait for upstream to fix it for a bit and only use this workaround as the last resort.
