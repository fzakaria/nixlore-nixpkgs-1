From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: build from source
Date: Sat, 16 Nov 2024 19:01:09 +0000
Message-ID: <356357.r2440789057@nixpkgs.nixlore.dev>
In-Reply-To: <356357@nixpkgs.nixlore.dev>
References: <356357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356357#pullrequestreview-2440789057
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@zowoq thanks for moving this to a source build now that we have the necessary SDKs 🚀 

I also testing the functionality with podman:

```
podman machine start
podman machine stop
podman machine info
```

Everything looks good

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>
