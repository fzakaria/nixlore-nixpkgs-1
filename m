From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 10 Dec 2025 14:30:20 +0000
Message-ID: <376299.c3637361575@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-3637361575
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bun fetch hook at the moment doesn't work with catalog.
At configuring bun store.
```
       > error: typescript@catalog: failed to resolve
       > error: @aws-sdk/client-sts@3.782.0 failed to resolve
       > error: @jsx-email/render@1.1.1 failed to resolve
       > error: @planetscale/database@1.19.0 failed to resolve
       > error: aws4fetch@1.0.20 failed to resolve
       > error: drizzle-orm@0.41.0 failed to resolve
       > error: postgres@3.4.7 failed to resolve
       > error: stripe@18.0.0 failed to resolve
       > error: ulid@catalog: failed to resolve
       > error: zod@catalog: failed to resolve
       > error: @typescript/native-preview@catalog: failed to resolve
       > error: typescript@catalog: failed to resolve
       > error: wrangler@4.50.0 failed to resolve
       > error: @cloudflare/vite-plugin@1.15.2 failed to resolve
       > error: @ibm/plex@6.4.1 failed to resolve
       > error: @jsx-email/render@1.1.1 failed to resolve
       > error: @kobalte/core@catalog: failed to resolve
       > error: @openauthjs/openauth@catalog: failed to resolve
       > error: @solidjs/meta@catalog: failed to resolve
       > error: @solidjs/router@catalog: failed to resolve
       > error: chart.js@4.5.1 failed to resolve
       > error: nitro@3.0.1-alpha.1 failed to resolve
       > error: solid-js@catalog: failed to resolve
       > error: vite@catalog: failed to resolve
       > error: zod@catalog: failed to resolve
```
