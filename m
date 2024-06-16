From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hatsu: init at 0.2.0
Date: Sun, 16 Jun 2024 04:43:23 +0000
Message-ID: <320173.r2121082747@nixpkgs.nixlore.dev>
In-Reply-To: <320173@nixpkgs.nixlore.dev>
References: <320173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320173#pullrequestreview-2121082747
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine, but fails at runtime; not sure how this is meant to be tested/used
```
2024-06-16T04:41:12.917607Z  INFO hatsu: Hatsu v0.2.0 "celluloid"
2024-06-16T04:41:12.917618Z  INFO hatsu: loading environment variables
Error: AppError { error: "environment variable not found", error_id: 2373cf99-cfee-4c07-af68-bee029a69843, error_details: None, status: 500, context: SpanTrace [] }
```
