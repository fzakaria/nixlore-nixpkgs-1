From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auth0-cli: 1.1.2 -> 1.4.0
Date: Fri, 05 Apr 2024 22:08:45 +0000
Message-ID: <301875.c2040693176@nixpkgs.nixlore.dev>
In-Reply-To: <301875@nixpkgs.nixlore.dev>
References: <301875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301875#issuecomment-2040693176
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 301875` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- auth0-cli

Build fails due to failure in the test suite.
```bash
error: builder for '/nix/store/4nfarslfq9irxjzl4ahsxw1sxdsw4k16-auth0-cli-1.4.0.drv' failed with exit code 1;
       last 10 log lines:
       >                                -     (string) (len=19) "usernamePlaceholder": (string) (len=25) "Username or email address",
       >                                  -     (string) (len=17) "wrong-credentials": (string) (len=26) "Wrong username or password",
       >                                   -     (string) (len=23) "wrong-email-credentials": (string) (len=23) "Wrong email or password"
       >                                 +    (string) (len=5) "login": (map[string]interface {}) (len=1) {
       >                                     +     (string) (len=5) "title": (string) (len=33) "Welcome friend, glad to have you!"
       >                                       }
       >                 Test:           TestFetchUniversalLoginBrandingData/it_uses_a_default_branding_theme_if_it_fails_to_fetch_it
       > FAIL
       > FAIL        github.com/auth0/auth0-cli/internal/cli 8.333s
```
