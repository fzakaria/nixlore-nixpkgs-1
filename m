From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Remove forcing static build on Windows
Date: Fri, 18 Oct 2024 13:52:58 +0000
Message-ID: <349540.c2422532138@nixpkgs.nixlore.dev>
In-Reply-To: <349540@nixpkgs.nixlore.dev>
References: <349540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349540#issuecomment-2422532138
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my local checks, this resulted in no rebuilds, as the default remains the same. This simply allows it to be overridden when desired by other callers. The need for this came up while I was working to enable cross compilation of a different package that needs libcurl to be dynamically linked on Windows.
