From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Juicefs
Date: Wed, 16 Oct 2024 17:36:14 +0000
Message-ID: <349073.c2417484304@nixpkgs.nixlore.dev>
In-Reply-To: <349073@nixpkgs.nixlore.dev>
References: <349073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349073#issuecomment-2417484304
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional info from the build failure:
```bash
error: builder for '/nix/store/ank9cmcmfv3mv9v6mfyi859gqfjdw45y-juicefs-1.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/gjzdg4gp5abv1azzj3j95n8dnv9ganby-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > # github.com/grafana/pyroscope-go/godeltaprof/internal/pprof
       > vendor/github.com/grafana/pyroscope-go/godeltaprof/internal/pprof/delta_mutex.go:30:20: undefined: runtime_cyclesPerSecond
       > vendor/github.com/grafana/pyroscope-go/godeltaprof/internal/pprof/proto.go:320:8: undefined: runtime_expandFinalInlineFrame
       For full logs, run 'nix log /nix/store/ank9cmcmfv3mv9v6mfyi859gqfjdw45y-juicefs-1.2.1.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-packer-1.11.2.drv-1/build/go-cache': Directory not empty
error: 1 dependencies of derivation '/nix/store/sgfb9vl4bc1mn1k2dnvfp94hby9wmnlv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rb2j6gvbsv0f3yq708bazd1dra109vzi-nixos-system-nixos-24.11.20241014.a3c0b3b.drv' failed to build
```
