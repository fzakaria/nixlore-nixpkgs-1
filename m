From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bazel_6: 6.3.2 -> 6.4.0
Date: Thu, 26 Oct 2023 22:31:07 +0000
Message-ID: <262238.c1781979505@nixpkgs.nixlore.dev>
In-Reply-To: <262238@nixpkgs.nixlore.dev>
References: <262238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262238#issuecomment-1781979505
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this error:

```
ERROR: /build/output/external/com_github_lyft_protoc_gen_star/BUILD.bazel:3:11: GoCompilePkg external/com_github_lyft_protoc_gen_star/protoc-gen-star.a [for tool] failed: (Exit 1): builder failed: error executing command (from target @com_github_lyft_protoc_gen_star//:protoc-gen-star) bazel-out/k8-opt-exec-2B5CBBC6/bin/external/go_sdk/builder_reset/builder compilepkg -sdk external/go_sdk -installsuffix linux_amd64 -src external/com_github_lyft_protoc_gen_star/artifact.go -src ... (remaining 81 arguments skipped)
compilepkg: missing strict dependencies:
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/artifact.go: import of "google.golang.org/protobuf/proto"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/artifact.go: import of "google.golang.org/protobuf/types/pluginpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/ast.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/ast.go: import of "google.golang.org/protobuf/types/pluginpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/entity.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/enum.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/enum.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/enum_value.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/enum_value.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/extension.go: import of "google.golang.org/protobuf/proto"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/extension.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/field.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/field.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/file.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/file.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/init_option.go: import of "github.com/spf13/afero"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/message.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/message.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/method.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/method.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/oneof.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/oneof.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/package.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/persister.go: import of "github.com/spf13/afero"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/persister.go: import of "google.golang.org/protobuf/proto"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/persister.go: import of "google.golang.org/protobuf/types/pluginpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/proto.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/service.go: import of "google.golang.org/protobuf/runtime/protoimpl"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/service.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/source_code_info.go: import of "google.golang.org/protobuf/types/descriptorpb"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/workflow.go: import of "google.golang.org/protobuf/proto"
        /build/output/execroot/envoy/external/com_github_lyft_protoc_gen_star/workflow.go: import of "google.golang.org/protobuf/types/pluginpb"
No dependencies were provided.
Check that imports in Go sources match importpath attributes in deps.
```
