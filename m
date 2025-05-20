From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: monitor
Date: Tue, 20 May 2025 06:49:46 +0000
Message-ID: <408811.c2893165780@nixpkgs.nixlore.dev>
In-Reply-To: <408811@nixpkgs.nixlore.dev>
References: <408811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408811#issuecomment-2893165780
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, I [forwarded this to upstream](https://github.com/elementary/monitor/issues?q=is%3Aissue%20state%3Aopen%20Vala%200.56.18).

A fast fix will be `find src/Resources -type f -exec sed -i -e 's,\[Compact\],,g' {} +` but I imagine upstream will know better why compact classes are used.
