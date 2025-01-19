From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.robotframework: 7.1.1 -> 7.2
Date: Sun, 19 Jan 2025 13:18:38 +0000
Message-ID: <375022.r2561004081@nixpkgs.nixlore.dev>
In-Reply-To: <375022@nixpkgs.nixlore.dev>
References: <375022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375022#pullrequestreview-2561004081
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Out of the 12 build errors, two of them are regressions:

* robotframework-tidy
* robotframework-tidy.dist

They start failing with this error:
```
Checking runtime dependencies for robotframework_tidy-4.15.0-py3-none-any.whl                                                                                                                                            
   - robotframework<7.2,>=4.0 not satisfied by version 7.2                                                                                                                                                                
```
