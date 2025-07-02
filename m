From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 20:10:07 +0000
Message-ID: <419604.c3029181026@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3029181026
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have no success with `fetchYarnDeps`. For one, there is a bug with the generated `yarn.lock` file where `@catalog:` and `@workspace:*` are unquoted (see this [issue](https://github.com/oven-sh/bun/issues/20774) I opened). So, I have to manually fix the `yarn.lock` file. But still I get:

```
 > Error: don't know how to download "workspace:packages/function"
```

I'm not sure if some functionality of bun isn't supported by yarn. Could someone with experience comment on that?

If someone wants to play around with what I currently have -> https://github.com/delafthi/nixpkgs/tree/push-osvqymqyytzl
