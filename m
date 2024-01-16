From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Tue, 16 Jan 2024 09:40:00 +0000
Message-ID: <281213.c1893383624@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1893383624
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro the error I'm seeing when reverting https://github.com/NixOS/nixpkgs/commit/9490738be7b6a33844e4faf192f168bb755539e6 on master is
```
       > Checking runtime dependencies for azure_mgmt_batch-17.0.0-py3-none-any.whl
       >   - msrest not installed
```
which is the same as on master.
