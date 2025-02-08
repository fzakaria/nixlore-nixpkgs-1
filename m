From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: 1.1.3 -> 1.2.0
Date: Sat, 08 Feb 2025 15:16:27 +0000
Message-ID: <379866.r2603873571@nixpkgs.nixlore.dev>
In-Reply-To: <379866@nixpkgs.nixlore.dev>
References: <379866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379866#pullrequestreview-2603873571
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM -- all build failures currently fail on master.

failures
✖ (Dependency failed)  browsr-1.21.0  2025-02-07  https://hydra.nixos.org/build/287934644
✖ (Dependency failed)  marimo-0.10.14  2025-02-08  https://hydra.nixos.org/build/288136840
✖ (Dependency failed)  private-gpt-0.6.2  2025-02-08  https://hydra.nixos.org/build/288136948
✖ (Dependency failed)  python3.12-altair-5.5.0  2025-02-08  https://hydra.nixos.org/build/288136963
✖ (Dependency failed)  python3.12-gradio-5.11.0  2025-02-08  https://hydra.nixos.org/build/288137077
✖ (Dependency failed)  python3.12-great-expectations-1.3.2  2025-02-08  https://hydra.nixos.org/build/288137083
✖ (Dependency failed)  python3.12-lancedb-0.18.0  2025-02-08  https://hydra.nixos.org/build/288137115
✖ (Dependency Failed)  python3.12-langgraph-0.2.56  2025-02-07  https://hydra.nixos.org/build/288118091
✖ (Dependency failed)  python3.12-narwhals-1.22.0  2025-02-08  https://hydra.nixos.org/build/288137177
✖ (Dependency failed)  python3.12-private-gpt-0.6.2  2025-02-08  https://hydra.nixos.org/build/288137217
✖ (Failed)  python3.12-pylance-0.22.0  2025-02-08  https://hydra.nixos.org/build/288137236
✖ (Dependency failed)  python3.12-skops-0.11.0  2025-02-08  https://hydra.nixos.org/build/288137326
✖ (Dependency failed)  streamlit-1.41.1  2025-02-08  https://hydra.nixos.org/build/288137713
✖ (Dependency failed)  python3.12-txtai-8.2.0  2025-02-08  https://hydra.nixos.org/build/288137359
✖ (Dependency failed)  python3.12-vega-4.1.0  2025-02-08  https://hydra.nixos.org/build/288137366
✖ (Dependency failed)  python3.13-acquire-3.17  2025-02-07  https://hydra.nixos.org/build/288021114
✖ (Dependency failed)  python3.13-altair-5.5.0  2025-02-08  https://hydra.nixos.org/build/288137386
✖ (Dependency failed)  python3.13-dissect-3.17.1  2025-02-07  https://hydra.nixos.org/build/288079720
✖ (Dependency failed)  python3.13-dissect-cobaltstrike-1.2.0  2025-02-07  https://hydra.nixos.org/build/287907823
✖ (Dependency failed)  python3.13-dissect-target-3.20.1  2025-02-07  https://hydra.nixos.org/build/287981917
✖ (Dependency failed)  python3.13-flow-record-3.18  2025-02-07  https://hydra.nixos.org/build/287960376
✖ (Dependency failed)  python3.13-gradio-5.11.0  2025-02-08  https://hydra.nixos.org/build/288137428
✖ (Dependency failed)  python3.13-great-expectations-1.3.2  2025-02-08  https://hydra.nixos.org/build/288137434
✖ (Failed)  python3.13-ibis-framework-9.5.0  2025-02-07  https://hydra.nixos.org/build/287970032
✖ (Dependency failed)  python3.13-lancedb-0.18.0  2025-02-08  https://hydra.nixos.org/build/288137468
✖ (Dependency failed)  python3.13-marimo-0.10.14  2025-02-08  https://hydra.nixos.org/build/288137497
✖ (Dependency failed)  python3.13-narwhals-1.22.0  2025-02-08  https://hydra.nixos.org/build/288137509
✖ (Failed)  python3.13-pylance-0.22.0  2025-02-08  https://hydra.nixos.org/build/288137555
✖ (Dependency failed)  python3.13-skops-0.11.0  2025-02-08  https://hydra.nixos.org/build/288137636
✖ (Dependency failed)  python3.13-streamlit-1.41.1  2025-02-08  https://hydra.nixos.org/build/288137644
✖ (Dependency failed)  python3.13-txtai-8.2.0  2025-02-08  https://hydra.nixos.org/build/288137661
✖ (Dependency failed)  python3.13-vega-4.1.0  2025-02-08  https://hydra.nixos.org/build/288137669

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
