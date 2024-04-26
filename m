From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Fri, 26 Apr 2024 18:45:15 +0000
Message-ID: <306372.c2079946089@nixpkgs.nixlore.dev>
In-Reply-To: <306372@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#issuecomment-2079946089
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saving these lines from the original PR.

Before setting `_JAVA_OPTIONS "${lib.optionalString antialiasFont "-Dswing.aatext=TRUE -Dawt.useSystemAAFontSettings=on"}"`

![image](https://github.com/NixOS/nixpkgs/assets/43863/64a9ee66-8216-444a-9951-5a20a65289b2)

After setting it.

![image](https://github.com/NixOS/nixpkgs/assets/43863/b9818c7e-ebfa-49e9-b52f-e3b473d3cd2a)
