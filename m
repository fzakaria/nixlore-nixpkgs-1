From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Fri, 24 Oct 2025 11:29:46 +0000
Message-ID: <411943.c3442645882@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3442645882
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm unable to connect to my Workspace any longer, here's the log:

```
2025-10-24T10:43.11Z [ Web    ]: [INFO] Allocating workspace region with registration code:REDACTED, device:REDACTED, session:REDACTED, id:REDACTED, protocol:Highlander, region:REDACTED
2025-10-24T10:43.11Z [ Web    ]: [INFO] Trying to get HTTP Config for endpoint URL
2025-10-24T10:43.11Z [ Web    ]: [INFO] Trying to send request using IPv4 endpoint URL: https://ws-broker-service.eu-west-1.amazonaws.com
2025-10-24T10:43.11Z [ Web    ]: [INFO] Retrieving AuthBlob from Session Storage
2025-10-24T10:43.11Z [ Web    ]: [INFO] Generating WSP 2.0 session context V2 streaming session auth details for resource type WORKSPACE
2025-10-24T10:43.11Z [ Web    ]: [INFO] Parsing extended endpoint gateway information for resource type WORKSPACE
2025-10-24T10:43.11Z [ Web    ]: [INFO] Parsing targeted endpoint gateway information for resource type WORKSPACE
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Connect::StartAttempts=1
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Connect::OpTime=266
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Connect::Error=0
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Connect::Fault=0
2025-10-24T10:43.11Z [ Web    ]: [INFO] Setting session to connect
2025-10-24T10:43.11Z [ Web    ]: [INFO] Rendered endpoint: https://eu-west-1.webclient.amazonworkspaces.com/stream
2025-10-24T10:43.11Z [ Web    ]: [INFO] Skipping stream context generation
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> StreamContextRequest::Error=0
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> StreamContextRequest::Fault=0
2025-10-24T10:43.11Z [ Web    ]: [INFO] Generating streaming inputs for DCV protocol on platform version NixOS 25.11 and client version 2025.0.5296
2025-10-24T10:43.11Z [ Web    ]: [INFO] Generating streaming token for undefined login and sessionId REDACTED
2025-10-24T10:43.11Z [ Web    ]: [INFO] Retrieving streaming gateway endpoint for QUIC protocol
2025-10-24T10:43.11Z [ Web    ]: [INFO] Checking support for multiple gateways for Platform Linux and app version 2025.0.5296
2025-10-24T10:43.11Z [ Web    ]: [INFO] Generating streaming inputs with multiple streaming gateways enabled
2025-10-24T10:43.11Z [ Web    ]: [INFO] Requesting streaming for workspace
2025-10-24T10:43.11Z [ Native ]: [INFO] Received stream request. Action = "STREAM"
2025-10-24T10:43.11Z [ Native ]: [INFO] Launching dcvclient...
2025-10-24T10:43.11Z [ Native ]: [ERROR] Unable to send connection parameters to dcv viewer
2025-10-24T10:43.11Z [ Web    ]: [INFO] Received Stream response details from Solo {"Version":"1.0","Action":"STREAM","ActionType":"RESPONSE","Payload":{"ExceptionType":"ProcessLaunchFailure","ErrorCode":"1","ErrorMessage":"Failed to launch insession process"}}
2025-10-24T10:43.11Z [ Web    ]: [ERROR] Failed to get Streaming details from native client {"ExceptionType":"ProcessLaunchFailure","ErrorCode":"1","ErrorMessage":"Failed to launch insession process"}
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Streaming::Error=0
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Streaming::Fault=1
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Session::Error=0
2025-10-24T10:43.11Z [ Web    ]: [INFO] Recording Metric-> Session::Fault=1
2025-10-24T10:43.22Z [ Native ]: [INFO] ShutDown Initiated
```

I tested with the same client on a Ubuntu and it worked immediately.

Do you have a clue what it could be?
