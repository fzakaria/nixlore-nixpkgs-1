From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 07:45:02 +0000
Message-ID: <359704.c2505451135@nixpkgs.nixlore.dev>
In-Reply-To: <359704@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#issuecomment-2505451135
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. Actionlint should help you to find syntax errors:

```
actionlint
.github/workflows/eval.yml:165:9: shellcheck reported issue in this script: SC1073:error:5:1: Couldn't parse this if expression. Fix to allow more checks [shellcheck]
    |
165 |         run: |
    |         ^~~~
.github/workflows/eval.yml:165:9: shellcheck reported issue in this script: SC1050:error:8:3: Expected 'then' [shellcheck]
    |
165 |         run: |
    |         ^~~~
.github/workflows/eval.yml:165:9: shellcheck reported issue in this script: SC1072:error:8:3: Expected 'then'. Fix any mentioned problems and try again [shellcheck]
    |
165 |         run: |
    |         ^~~~
.github/workflows/eval.yml:165:9: shellcheck reported issue in this script: SC1133:error:8:3: Unexpected start of line. If breaking lines, |/||/&& should be at the end of the previous one [shellcheck]
    |
165 |         run: |
    |         ^~~~
```
