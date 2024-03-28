From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Thu, 28 Mar 2024 19:24:24 +0000
Message-ID: <283878.c2025946088@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-2025946088
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy that error seemed to be specific to using geckodriver (which I used initially because I don't think any other browsers build on darwin), but I didn't find an easy workaround.

Changed to using chromium for the tests and restricting tests to linux -- seems to be working now.
