From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.opentelemetry-proto: fix `protobuf` version
Date: Tue, 15 Oct 2024 11:10:54 +0000
Message-ID: <348738.c2413592910@nixpkgs.nixlore.dev>
In-Reply-To: <348738@nixpkgs.nixlore.dev>
References: <348738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348738#issuecomment-2413592910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'protobuf':
  protobuf 5.28.2 (/nix/store/f3x1d3vk75d1vg31w1d4qpbynka6ywiv-python3.12-protobuf-5.28.2)
    dependency chain:
      this derivation: /nix/store/7lb3ck5mn43yrhjpi39xhkabc7fd7x66-python3.12-opentelemetry-exporter-otlp-proto-http-1.26.0
      ...depending on: /nix/store/dqis9l8wrgbgx9r8f7r971d37mh65z47-python3.12-googleapis-common-protos-1.63.1
      ...depending on: /nix/store/f3x1d3vk75d1vg31w1d4qpbynka6ywiv-python3.12-protobuf-5.28.2
  protobuf 4.25.4 (/nix/store/v2xzzd7nskyx2yz7xzyk50qvgl7bixyq-python3.12-protobuf-4.25.4)
    dependency chain:
      this derivation: /nix/store/7lb3ck5mn43yrhjpi39xhkabc7fd7x66-python3.12-opentelemetry-exporter-otlp-proto-http-1.26.0
      ...depending on: /nix/store/49c3vvmjiyp0pwvmsw6905kr4zcfs66c-python3.12-opentelemetry-exporter-otlp-proto-common-1.26.0
      ...depending on: /nix/store/immawqcr5rj35zqk4c19ss23ya2610dk-python3.12-opentelemetry-proto-1.26.0
      ...depending on: /nix/store/v2xzzd7nskyx2yz7xzyk50qvgl7bixyq-python3.12-protobuf-4.25.4

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```

:')
