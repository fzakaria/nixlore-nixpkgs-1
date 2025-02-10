From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Mon, 10 Feb 2025 11:55:57 +0000
Message-ID: <358638.c2647772975@nixpkgs.nixlore.dev>
In-Reply-To: <358638@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#issuecomment-2647772975
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we probably should backport this because the browser versions on stable no longer match the recommended upstream browser versions for playwright. This is not a problem most of the time, but sometimes there are edge cases when the browser versions diverge too far.
