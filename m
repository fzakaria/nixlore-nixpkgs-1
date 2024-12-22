From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-go-grpc: adopt
Date: Sun, 22 Dec 2024 13:41:47 +0000
Message-ID: <365488.c2558461015@nixpkgs.nixlore.dev>
In-Reply-To: <365488@nixpkgs.nixlore.dev>
References: <365488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365488#issuecomment-2558461015
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be good to raise an issue upstream, too.

I don't see this as an issue. Usually, generated code is committed to the repository as part of the version. However, some projects choose to generate code at build time. In such cases, there will inevitably be situations where the generated code is incompatible with the dependencies, due to differences in the versions of the generation tools.

> Also, did you confirm that it really needs 1.3.0 and can't be bumped to e.g. 1.4.x etc?

I can check it, but I don't think it's particularly important. As I mentioned earlier, the compatibility between code generation tools and libraries is quite complex, especially with gRPC and Protobuf. Given the current situation, I believe it's enough to stay aligned with the upstream.
