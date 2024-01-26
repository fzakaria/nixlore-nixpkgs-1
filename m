From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: unpin go
Date: Fri, 26 Jan 2024 02:02:28 +0000
Message-ID: <282237.rc1467155694@nixpkgs.nixlore.dev>
In-Reply-To: <282237.patch.e027727e757f@nixpkgs.nixlore.dev>
References: <282237@nixpkgs.nixlore.dev> <282237.patch.e027727e757f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282237#discussion_r1467155694
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/go120-compatibility.patch b/pkgs/tools/networking/ssl-proxy/go120-compatibility.patch
> @@ -0,0 +1,18 @@
> [...]
> +
> +--- a/reverseproxy/reverseproxy.go
> ++++ b/reverseproxy/reverseproxy.go
> +@@ -32,7 +32,7 @@ func newDirector(target *url.URL, extraDirector func(*http.Request)) func(*http.
> + 		} else {
> + 			req.URL.RawQuery = targetQuery + "&" + req.URL.RawQuery
> + 		}
> +-		if _, ok := req.Header["User-Agent"]; !ok {

TIL about patches. I am going to put up a PR upstream, then :-)
