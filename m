From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Sun, 16 Jun 2024 06:13:17 +0000
Message-ID: <320127.c2171073938@nixpkgs.nixlore.dev>
In-Reply-To: <320127@nixpkgs.nixlore.dev>
References: <320127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320127#issuecomment-2171073938
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for PR.

Unfortunetely this PR seems to cause some regressions:

```
3 packages failed to build:
elmPackages.elm-land elmPackages.elm-pages elmPackages.elm-verify-examples
```

Which is not directly related to your changes but to the updates of the packages I believe. I think we will need to resolve these.
