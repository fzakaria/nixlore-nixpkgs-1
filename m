From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickwit: 0.8.0 -> 0.8.1, default config file
Date: Wed, 03 Apr 2024 23:54:10 +0000
Message-ID: <300660.c2035821998@nixpkgs.nixlore.dev>
In-Reply-To: <300660@nixpkgs.nixlore.dev>
References: <300660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300660#issuecomment-2035821998
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not close to a keyboard for long enough to push a commit, but here is an example.
```
  checkFlags = [
    # tries to make a network access
    "--skip=sinks::loki::tests::healthcheck_grafana_cloud"
```
so it shoulb be something like `--skip='actors::indexer::tests::test_indexer_triggers_commit_on_timeout`

I should have time this weekend, I'm just posting this in case you have time before.
