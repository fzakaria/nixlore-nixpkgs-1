From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Fri, 31 Jan 2025 10:51:48 +0000
Message-ID: <373461.c2626915753@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2626915753
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the useful command I'm not familiar with bash enough to be fluent in reading the `buildWebViewerFeaturesCargoOption=${buildWebViewerFeatures:+--features=}${buildWebViewerFeatures// /,}` so I prefer to leave you dealing with that in subsequent PR, as if there is a syntax error I don't see myself fixing it.

For the 2 other comments, it makes lots of sense. Thanks for the time taken to share the knowledge. I'll let you merged those 2 to avoid more roundtrip in your python rerun sdk fix PR.

Have a nice day.
