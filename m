From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTracing should be dropped
Date: Mon, 28 Oct 2024 05:54:01 +0000
Message-ID: <261927.c2440612519@nixpkgs.nixlore.dev>
In-Reply-To: <261927@nixpkgs.nixlore.dev>
References: <261927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261927#issuecomment-2440612519
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

List of packages (and pings for their maintainers):

- [ ] opentracing, @Rakesh4G
- [x] opentracing-cpp, @rbvermaa
- [x] python3Packages.opentracing, @Rakesh4G
- [x] python3Packages.jaeger-client, maintainerless
- [ ] haskellPackages.opentracing, maintainerless
- [ ] haskellPackages.opentracing-wai, maintainerless
- [ ] haskellPackages.opentracing-jaeger, maintainerless
- [ ] haskellPackages.opentracing-zipkin-v2, maintainerless
- [ ] haskellPackages.opentracing-zipkin-v1, maintainerless
- [ ] haskellPackages.opentracing-http-client, maintainerless
- [ ] haskellPackages.opentracing-zipkin-common, maintainerless
- [ ] haskellPackages.lightstep-haskell ("LightStep OpenTracing client library"), maintainerless
- [x] Nginx module `opentracing`, maintainerless

And a single remaining dependent:
- [x] python3Packages.gevent, @bjornfor 

**Note for prospective helpers: It's probably best to wait until after the feature freeze to drop any packages.**
