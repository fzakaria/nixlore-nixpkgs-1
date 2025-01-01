From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron
Date: Wed, 01 Jan 2025 18:44:54 +0000
Message-ID: <370014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370014
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

update to latest nixos-unstable

1. build  electron

## Build log

Build Log
```
error: builder for '/nix/store/3xmv4rw48h2dfl4ij77dmqjzhiq4rli4-electron-unwrapped-31.7.6.drv' failed with exit code 1;
       last 25 log lines:
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:337:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >   337 |     Base::template CallIfEnabled(
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:352:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >   352 |     Base::template Trace([&](typename Base::TraceContext ctx) {
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:499:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >   499 |     Base::template Trace([&](typename Base::TraceContext ctx) {
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:1050:22: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >  1050 |       Base::template TraceWithInstances(instances, std::move(lambda));
       >       |                      ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:1064:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >  1064 |     Base::template Trace([&](typename Base::TraceContext ctx) {
       >       |                    ^
       > 6 errors generated.
       > [2641/50420] CXX obj/third_party/perfetto/src/tracing/client_api_without_backends/tracing.o
       > [2642/50420] CXX obj/third_party/perfetto/src/trace_processor/importers/proto/minimal/track_event_tracker.o
       > [2643/50420] CXX obj/third_party/perfetto/src/tracing/client_api_without_backends/track_event_state_tracker.o
       > [2644/50420] CXX obj/third_party/perfetto/src/trace_processor/importers/proto/minimal/track_event_parser.o
       > [2645/50420] CXX obj/third_party/perfetto/src/tracing/ipc/producer/producer/producer_ipc_client_impl.o
       > [2646/50420] CXX obj/third_party/perfetto/src/tracing/ipc/consumer/consumer/consumer_ipc_client_impl.o
       > [2647/50420] CXX obj/third_party/perfetto/src/tracing/client_api_without_backends/tracing_muxer_impl.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/3xmv4rw48h2dfl4ij77dmqjzhiq4rli4-electron-unwrapped-31.7.6.drv'.
error: 1 dependencies of derivation '/nix/store/gdv223k0cfmci49q0pp722wg8fpxra7s-electron-31.7.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hwwh4l0hxsgi9nbm5s3bybdg35cbj7zi-heroic-unwrapped-2.15.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/746b01m81nl2npmk6q5mgv5wl5f5zggc-heroic-2.15.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fs0p6iagica20pir6j3669g84469n10w-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w3c523j9zk12qy2bjd4byi6bhllphpxb-nixos-system-nixos-25.05.20241229.88195a9.drv' failed to build
```
and here is the full log:
[log.txt](https://github.com/user-attachments/files/18286334/log.txt)

## Additional context

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
## Notify maintainers

@yayayayaka @teutat3s
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370014
