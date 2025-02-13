From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylsqpack: 0.3.18 -> 0.3.19
Date: Thu, 13 Feb 2025 16:07:56 +0000
Message-ID: <380972.c2657076270@nixpkgs.nixlore.dev>
In-Reply-To: <380972@nixpkgs.nixlore.dev>
References: <380972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380972#issuecomment-2657076270
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380972`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.vllm
- python312Packages.vllm.dist
- vllm
- vllm.dist

  :x: 10 packages failed to build:

- python312Packages.elastic-apm
- python312Packages.elastic-apm.dist
- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python313Packages.elastic-apm
- python313Packages.elastic-apm.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- wapiti
- wapiti.dist

  :white_check_mark: 131 packages built:

- dep-scan
- dep-scan.dist
- dnsdiag
- dnsdiag.dist
- dyndnsc
- dyndnsc.dist
- linode-cli
- linode-cli.dist
- mitmproxy (python312Packages.mitmproxy)
- mitmproxy.dist (python312Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- netbox
- python312Packages.aioprometheus
- python312Packages.aioprometheus.dist
- python312Packages.aioquic
- python312Packages.aioquic.dist
- python312Packages.cloudevents
- python312Packages.cloudevents.dist
- python312Packages.entrance
- python312Packages.entrance-with-router-features
- python312Packages.entrance-with-router-features.dist
- python312Packages.entrance.dist
- python312Packages.httpx-socks
- python312Packages.httpx-socks.dist
- python312Packages.hypercorn
- python312Packages.hypercorn.dist
- python312Packages.json-logging
- python312Packages.json-logging.dist
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.openapi3
- python312Packages.openapi3.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python312Packages.pylsqpack
- python312Packages.pylsqpack.dist
- python312Packages.quart
- python312Packages.quart-cors
- python312Packages.quart-cors.dist
- python312Packages.quart.dist
- python312Packages.sanic
- python312Packages.sanic-auth
- python312Packages.sanic-auth.dist
- python312Packages.sanic-testing
- python312Packages.sanic-testing.dist
- python312Packages.sanic-testing.testsout
- python312Packages.sanic.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.aioprometheus
- python313Packages.aioprometheus.dist
- python313Packages.aioquic
- python313Packages.aioquic.dist
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.entrance
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.entrance.dist
- python313Packages.httpx-socks
- python313Packages.httpx-socks.dist
- python313Packages.hypercorn
- python313Packages.hypercorn.dist
- python313Packages.json-logging
- python313Packages.json-logging.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.mitmproxy
- python313Packages.mitmproxy.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.openapi3
- python313Packages.openapi3.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pylsqpack
- python313Packages.pylsqpack.dist
- python313Packages.quart
- python313Packages.quart-cors
- python313Packages.quart-cors.dist
- python313Packages.quart.dist
- python313Packages.sanic
- python313Packages.sanic-auth
- python313Packages.sanic-auth.dist
- python313Packages.sanic-testing
- python313Packages.sanic-testing.dist
- python313Packages.sanic-testing.testsout
- python313Packages.sanic.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- searxng
- searxng.dist
