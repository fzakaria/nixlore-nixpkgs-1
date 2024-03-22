From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: init at 2.10.1
Date: Fri, 22 Mar 2024 09:07:00 +0000
Message-ID: <291647.r1954290677@nixpkgs.nixlore.dev>
In-Reply-To: <291647@nixpkgs.nixlore.dev>
References: <291647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291647#pullrequestreview-1954290677
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this package works. I was successful in running some local interference via this command:

```command
local-ai --models-path ~/.local/share/localai/models --upload-path /tmp/upload --backend-assets-path /tmp/assets --threads 16  --preload-models '[{"url": "github:go-skynet/model-gallery/mistral.yaml"}]'
```

It would be nice if the default location for all these state directories wouldn't point to the store, but since its easy to fix this by passing the right flags, fixing this is not a requirement to get this merged IMO.

Reviewed-by: DavHau <DavHau@users.noreply.github.com>
