From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: init at 0.1.0
Date: Wed, 22 Jan 2025 17:35:31 +0000
Message-ID: <373289.c2607859906@nixpkgs.nixlore.dev>
In-Reply-To: <373289@nixpkgs.nixlore.dev>
References: <373289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373289#issuecomment-2607859906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
thread 38949807 panic: no macOS SDK found
/private/tmp/nix-build-bold-0.1.0.drv-1/source/test/test.zig:18:87: 0x104d356ef in addTests (build)
    opts.macos_sdk = std.zig.system.darwin.getSdk(b.allocator, builtin.target) orelse @panic("no macOS SDK found");
                                                                                      ^
/private/tmp/nix-build-bold-0.1.0.drv-1/source/build.zig:98:38: 0x104cf9f97 in build (build)
    test_step.dependOn(tests.addTests(b, exe, .{
                                     ^
/nix/store/cjga11fv11521652y515qv5kisvn889p-zig-0.13.0/lib/zig/std/Build.zig:2116:33: 0x104cde87b in runBuild__anon_8412 (build)
        .Void => build_zig.build(b),
                                ^
/nix/store/cjga11fv11521652y515qv5kisvn889p-zig-0.13.0/lib/zig/compiler/build_runner.zig:301:29: 0x104cd97d7 in main (build)
        try builder.runBuild(root);
                            ^
/nix/store/cjga11fv11521652y515qv5kisvn889p-zig-0.13.0/lib/zig/std/start.zig:524:37: 0x104ce0ebf in main (build)
            const result = root.main() catch |err| {
                                    ^
???:?:?: 0x18cbc0273 in ??? (???)
???:?:?: 0x985bffffffffffff in ??? (???)
```
