From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Sun, 13 Jul 2025 17:59:03 +0000
Message-ID: <423311.c3067197218@nixpkgs.nixlore.dev>
In-Reply-To: <423311@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#issuecomment-3067197218
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a thorough code review when that plugin was first announced, and found it lacking a bit. The author did improve it substantially (not just from my comments) since then, but I did not recheck yet. One of the pain points I had, was that the plugin at that point in time did store credentials for githup copilot in plain text instead of using the system password store. Is that something that you found resolved already? In a cursory look, I found some references to a llm based password storage that may be better, but haven't had the time to look into that.
