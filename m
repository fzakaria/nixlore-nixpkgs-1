From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptpad: missing coreutils
Date: Tue, 20 May 2025 06:02:05 +0000
Message-ID: <408753.c2893061988@nixpkgs.nixlore.dev>
In-Reply-To: <408753@nixpkgs.nixlore.dev>
References: <408753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408753#issuecomment-2893061988
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Frankly don't know about the sheets bug you described, update doesn't touch onlyoffice so that likely didn't change

I have this issue in stable (v2024.9.0). When I try to download, I get errors like this in a browser console:

```text
Content-Security-Policy: The page’s settings blocked a JavaScript eval (script-src) from being executed because it violates the following directive: “script-src 'self' resource: https://example.com/” (Missing 'unsafe-eval')
Content-Security-Policy: The page’s settings blocked an inline script (script-src-elem) from being executed because it violates the following directive: “script-src 'self' resource: https://example.com/”
The resource from “https://example.com/common/onlyoffice/dist/x2t/x2t.js?ver=2024.9.0-1747639749265” was blocked due to MIME type (“text/html”) mismatch (X-Content-Type-Options: nosniff).

Require.js threw a Script Error. This probably means you're missing a dependency for CryptPad.
It is recommended that the admin of this server runs `npm install` to get the latest code, then modify their cache version.
Best of luck,
The CryptPad Developers
```

And the download stuck at `Converting...`. Not creating an issue yet because I'm not 100% sure that's not my configuration or upstream issue.
