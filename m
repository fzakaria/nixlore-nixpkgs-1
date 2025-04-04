From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redlib: harden systemd service
Date: Fri, 04 Apr 2025 09:54:45 +0000
Message-ID: <395856.r2742437167@nixpkgs.nixlore.dev>
In-Reply-To: <395856@nixpkgs.nixlore.dev>
References: <395856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395856#pullrequestreview-2742437167
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When running the tests locally, I get the error:
```console
machine # [   68.237866] redlib[667]:  ERROR redlib::oauth > Failed to create OAuth client. Retrying in 5 seconds...
machine # [   73.245215] redlib[667]:  ERROR redlib::oauth > Failed to create OAuth client. Retrying in 5 seconds...
machine # [   78.251961] redlib[667]:  ERROR redlib::oauth > Failed to create OAuth client. Retrying in 5 seconds...
machine # [   83.261010] redlib[667]:  ERROR redlib::oauth > Failed to create OAuth client. Retrying in 5 seconds...
```

Not sure what the issue is exactly but there are some inconsistencies with upstream's service that may be causing this. https://github.com/redlib-org/redlib/blob/dbdc4fc2a3c8e0d288ee5b16f21a457a5eaa54bd/contrib/redlib.service.
