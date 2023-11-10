From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.geoalchemy2: modernize
Date: Fri, 10 Nov 2023 23:26:21 +0000
Message-ID: <266699.r1725786548@nixpkgs.nixlore.dev>
In-Reply-To: <266699@nixpkgs.nixlore.dev>
References: <266699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266699#pullrequestreview-1725786548
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/266699

4 packages failed to build:
python310Packages.flask-admin python310Packages.flask-admin.dist python311Packages.flask-admin python311Packages.flask-admin.dist

4 packages built:
python310Packages.geoalchemy2 python310Packages.geoalchemy2.dist python311Packages.geoalchemy2 python311Packages.geoalchemy2.dist
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
